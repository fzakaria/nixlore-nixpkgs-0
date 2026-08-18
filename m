From: "loikg" <loikg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/opencloud:_6.2_=E2=86=92_7.0_silently_breaks_existing?= =?utf-8?q?_installs_(missing_sharing.service=5Faccount_in_opencloud.yaml)?=
Date: Tue, 18 Aug 2026 00:38:16 +0000
Message-ID: <523669.c5321970932@nixpkgs.nixlore.dev>
In-Reply-To: <523669@nixpkgs.nixlore.dev>
References: <523669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523669#issuecomment-5321970932
X-GitHub-Login: loikg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much @sun617 this helped me solve the issue after upgrading.

I just want to bring up a correction based on my testing and upstream PR linked above, if you go with the environment variable route the variable name for the service account id is `SHARING_SERVICE_ACCOUNT` not `SHARING_SERVICE_ACCOUNT_ID`.
