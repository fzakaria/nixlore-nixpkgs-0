From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 19:43:31 +0000
Message-ID: <500971.c4085151298@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4085151298
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But you sort it between discovering and grouping?

On 18 March 2026 16:13:46 UTC, Jacek Galowicz ***@***.***> wrote:
>@tfc commented on this pull request.
>
>
>
>> +                if all(
>+                    not parent.absolute().is_relative_to(existing_path)
>+                    for existing_path, _ in unique_mounts
>+                ):
>
>it's not really, because we might be adding a path that is a shorter prefix than what is already inside.
>
