From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrix: init at 2.5
Date: Wed, 12 Nov 2025 17:35:03 +0000
Message-ID: <446648.rc2519210288@nixpkgs.nixlore.dev>
In-Reply-To: <446648.r3454651472@nixpkgs.nixlore.dev>
References: <446648@nixpkgs.nixlore.dev> <446648.r3454651472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446648#discussion_r2519210288
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetrix/cuserid_compat.h b/pkgs/by-name/te/tetrix/cuserid_compat.h
> @@ -0,0 +1,21 @@
> +#ifdef __APPLE__

I think it's worth a try to ask upstream about replacing the deprecated `cuserid` with something more portable (`getenv("LOGNAME")` would be my pick) instead of managing this patch downstream.
