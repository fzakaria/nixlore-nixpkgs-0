From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefisettings: 0-unstable-2024-11-28 -> 0-unstable-2025-07-29
Date: Wed, 29 Oct 2025 17:46:12 +0000
Message-ID: <456014.r3395007155@nixpkgs.nixlore.dev>
In-Reply-To: <456014@nixpkgs.nixlore.dev>
References: <456014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456014#pullrequestreview-3395007155
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 👍
```console
> sudo ./uefisettings get 'Blue Tooth Enable' | grep -v selector
[sudo: authenticate] Password:
GetResponseList {
    responses: [
        GetResponse {
            backend: Backend::Hii,
            question: Question {
                name: "Blue Tooth Enable",
                answer: "Enabled",
                options: [
                    "Disabled",
                    "Enabled ",
                ],
                help: "Enable or disable Blue Tooth",
            },
            is_translated: false,
        },
    ],
}
```
---

The `ubuntu-24.04-arm` runner is currently unable to accept new jobs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456014`
Commit: `5ef9cad89bffae0849d4a5d02fb704229c046a9e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uefisettings

Reviewed-by: kachick <kachick@users.noreply.github.com>
