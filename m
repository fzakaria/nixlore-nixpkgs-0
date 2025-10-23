From: "jart" <jart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Thu, 23 Oct 2025 21:54:24 +0000
Message-ID: <454770.c3439371858@nixpkgs.nixlore.dev>
In-Reply-To: <454770@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#issuecomment-3439371858
X-GitHub-Login: jart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven’t made any changes to it. I just put it in the repo so people will
have an easier time running make. If there’s a nix package for it then you
should use that.

On Thu, Oct 23, 2025 at 11:38 AM Farid Zakaria ***@***.***>
wrote:

> *fzakaria* left a comment (NixOS/nixpkgs#454770)
> <https://github.com/NixOS/nixpkgs/pull/454770#issuecomment-3438555803>
>
> oh i see double-conversion is a Google library.
> is it duplicated in the json.cpp codebase?
>
> Is there any modifications in your version that are different from
> upstream?
> Can I somehow configure cmake to use it if it's provided by the system
> instead?
>
> It already exists in nixpkgs
>
> https://search.nixos.org/packages?channel=25.05&show=double-conversion&query=double-conversion
>
> Last option would be to manually prune it from the lib folder and have the
> pkg-config point to the nixpkgs one instead.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/454770#issuecomment-3438555803>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAMA3RLM3MO5XKD3SDLY4L3ZEOBBAVCNFSM6AAAAACJ64RZWSVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTIMZYGU2TKOBQGM>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
