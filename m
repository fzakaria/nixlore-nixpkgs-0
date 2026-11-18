From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: explicitly allow AI for limited copy editing
Date: Wed, 18 Nov 2026 11:33:15 +0000
Message-ID: <589256.rc4613230068@nixpkgs.nixlore.dev>
In-Reply-To: <589256.rc4595425455@nixpkgs.nixlore.dev>
References: <589256@nixpkgs.nixlore.dev> <589256.rc4595425455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589256#discussion_r4613230068
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -965,7 +965,7 @@ The following situations are fully or partially exempt:
>  
>  * Use of standard community automation is exempt, such as `nix-update`, the official Nixpkgs CI bots, the @r-ryantm update bot, other maintainer‐approved bots that run update scripts, and the Nixpkgs security tracker bot.
>  
> -* Use of AI tools for research, testing, debugging, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.
> +* Use of AI tools for research, testing, debugging, copy editing, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.

@rhendric's concern makes sense, and their understanding of what is and isn't appropriate matches mine. I think having the LLM output needing review before being posted is implied by the "if no substantial amount of their output" text, but given the point of this PR is to make things explicit that aren't currently obvious to everyone, I think it's worth being clear here.
