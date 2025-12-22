From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: tests: Improve Selenium clickthrough test
Date: Mon, 22 Dec 2025 04:24:42 +0000
Message-ID: <455341.rc2638587691@nixpkgs.nixlore.dev>
In-Reply-To: <455341.patch.709b724c129b@nixpkgs.nixlore.dev>
References: <455341@nixpkgs.nixlore.dev> <455341.patch.709b724c129b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455341#discussion_r2638587691
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus/ui.nix b/nixos/tests/prometheus/ui.nix
> @@ -18,20 +20,86 @@
> [...]
> +
> +                  # Do a Prometheus query
> +                  query_box = driver.find_element(
> +                    By.XPATH, "//div[@role='textbox']")
> +                  query_box.click()
> +                  query_box.send_keys("up")
> +
> +                  query_execute_button = driver.find_element(

unused variable assignment
