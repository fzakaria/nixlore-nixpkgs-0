From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: add age setting to automatic dump
Date: Mon, 20 Oct 2025 13:20:55 +0000
Message-ID: <450761.rc2445003833@nixpkgs.nixlore.dev>
In-Reply-To: <450761.patch.7bf1b4d04a75@nixpkgs.nixlore.dev>
References: <450761@nixpkgs.nixlore.dev> <450761.patch.7bf1b4d04a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450761#discussion_r2445003833
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -121,6 +121,9 @@
>  
>  - Zig 0.12 has been removed.
>  
> +- `services.forgejo.dump.age` is now enabled by default with a value of `4w`. This default implies the deletion of dumps older than 4 weeks.
> +  Differing from the previous behaviour, which was not to clean up the dump directory. This new behaviour could result in data loss, depending on the use case.

The second line should be deleted.
