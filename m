From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: 2.1.3 -> 2.5.1; upstream fixes for tests using hardcoded /tmp/ paths
Date: Tue, 14 Apr 2026 06:45:35 +0000
Message-ID: <502188.rc3077574559@nixpkgs.nixlore.dev>
In-Reply-To: <502188.rc3066197845@nixpkgs.nixlore.dev>
References: <502188@nixpkgs.nixlore.dev> <502188.rc3066197845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502188#discussion_r3077574559
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borgmatic/fix-hardcoded-tmp-in-tests.patch b/pkgs/by-name/bo/borgmatic/fix-hardcoded-tmp-in-tests.patch
> @@ -0,0 +1,115 @@
> +--- a/tests/unit/test_logger.py
> ++++ b/tests/unit/test_logger.py
> +@@ -699,7 +699,7 @@
> +     )
> + 
> + 
> +-def test_configure_logging_to_log_file_instead_of_syslog():
> ++def test_configure_logging_to_log_file_instead_of_syslog(tmp_path):

me too 🙏
