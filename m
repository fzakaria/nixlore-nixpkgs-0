From: "BadMomber" <BadMomber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Mon, 02 Feb 2026 18:07:24 +0000
Message-ID: <473262.rc2755617578@nixpkgs.nixlore.dev>
In-Reply-To: <473262.rc2695143434@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.rc2695143434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2755617578
X-GitHub-Login: BadMomber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    license = licenses.unfree;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    maintainers = with maintainers; [ badmomber ];
> +    mainProgram = "eventsourcingdb";
> +  };

Should be fine now
