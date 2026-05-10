From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Sun, 10 May 2026 16:13:38 +0000
Message-ID: <508784.c4415743731@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4415743731
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebuilding like 50 times i finally got the fronted in to the output. Could you guys please verify that it now builds with no hash mismatches. Thank you for testing @pedorich-n @snue

```
> find /nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3 -name index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/v3/static/site/pages/error-502/index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/v3/static/site/pages/error-501/index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/v3/static/site/pages/error-503/index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/v3/static/site/pages/error-500/index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/v3/static/site/pages/error-404/index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/v3/static/site/pages/error-504/index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/v3/static/site/pages/error-5xx/index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/v3/static/site/pages/holding-page-503/index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/v3/index.html
/nix/store/ylqlxvw1rv89xp88rh42d184pq0lji3c-netdata-2.10.3/share/netdata/web/index.html
```
