From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprproxlock: 0.1.1 -> 0.1.2
Date: Fri, 28 Aug 2026 18:32:36 +0000
Message-ID: <557192.c5456294491@nixpkgs.nixlore.dev>
In-Reply-To: <557192@nixpkgs.nixlore.dev>
References: <557192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557192#issuecomment-5456294491
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>  make a separate commit before the update commit implementing @MiniHarinn's suggestion
>
>Doesn't it make more sense to only have 1 commit? CONTRIBUTING.md says `Create one commit for each logical unit.` (or maybe I understood wrong)

Yes, and this is a logical unit. What I'm after is commit A for fixing
tests, and commit B updating the version and `cargoHash` of the
derivation.

On 28.08.2026 06:08, Username404-59 wrote:
>@Username404-59 commented on this pull request.
>
>
>
>> @@ -32,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>     dbus
>   ];
>
>+  doCheck = false;
>
>> Those failures were just unpatched shebangs, so i suggest patching them instead of disabling the check phase.
>
>Will do 👍
>
>>  make a separate commit before the update commit implementing @MiniHarinn's suggestion
>
>Doesn't it make more sense to only have 1 commit? CONTRIBUTING.md says `Create one commit for each logical unit.` (or maybe I understood wrong)
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/557192#discussion_r3880821297
>You are receiving this because your review was requested.
>
>Message ID: ***@***.***>
Best wishes,
--
Dom Rodriguez
