From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 13:53:08 +0000
Message-ID: <500971.c4098111207@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4098111207
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works in the other PR:)

On 20 March 2026 13:04:30 UTC, Jacek Galowicz ***@***.***> wrote:
>@tfc commented on this pull request.
>
>
>
>> @@ -37,13 +37,20 @@ python3Packages.buildPythonApplication {
>   inherit pname version;
>   pyproject = true;
> 
>-  src = lib.cleanSource ./.;
>+  src = lib.cleanSource ./nix-required-mounts;
>
>your suggestion to provide a pytest hook transitively made it necessary to give this project a real python package structure. if you check the code out and can make it work without this structure, i am happy to accept your patch.
>
