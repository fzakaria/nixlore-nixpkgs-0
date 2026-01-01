From: "sinelaw" <sinelaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Thu, 01 Jan 2026 16:42:27 +0000
Message-ID: <475139.c3703886393@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3703886393
X-GitHub-Login: sinelaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll fix the warnings in the next release

On Thu, 1 Jan 2026, 18:00 Martin Häcker, ***@***.***> wrote:

> *dwt* left a comment (NixOS/nixpkgs#475139)
> <https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3703849946>
>
> @sinelaw <https://github.com/sinelaw> Building fresh in nix produces some
> warnings for me:
>
> warning: unused import: `std::fs`
>  --> src/services/process_limits.rs:9:5
>   |
> 9 | use std::fs;
>   |     ^^^^^^^
>   |
>   = note: `#[warn(unused_imports)]` (part of `#[warn(unused)]`) on by default
>
> warning: unused import: `std::path::PathBuf`
>   --> src/services/process_limits.rs:11:5
>    |
> 11 | use std::path::PathBuf;
>    |     ^^^^^^^^^^^^^^^^^^
>
> warning: unused variable: `cmd`
>   --> src/services/process_limits.rs:27:36
>    |
> 27 |     pub fn apply_to_command(&self, cmd: &mut tokio::process::Command) -> io::Result<()> {
>    |                                    ^^^ help: if this is intentional, prefix it with an underscore: `_cmd`
>    |
>    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default
>
> warning: `fresh-editor` (lib) generated 3 warnings (run `cargo fix --lib -p fresh-editor` to apply 2 suggestions)
> warning: unused variable: `gpm_client`
>    --> src/main.rs:624:9
>     |
> 624 |         gpm_client,
>     |         ^^^^^^^^^^ help: try ignoring the field: `gpm_client: _`
>     |
>     = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default
>
> warning: `fresh-editor` (bin "fresh" test) generated 1 warning
> warning: `fresh-editor` (lib test) generated 3 warnings (3 duplicates)
>
> is this something you want / can fix?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3703849946>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAUQNBQYWYJ6CJYBWEI37T4EVAC5AVCNFSM6AAAAACQIKWMBSVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTOMBTHA2DSOJUGY>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
