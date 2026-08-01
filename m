From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/opencloud:_6.2_=E2=86=92_7.0_silently_breaks_existing?= =?utf-8?q?_installs_(missing_sharing.service=5Faccount_in_opencloud.yaml)?=
Date: Sat, 01 Aug 2026 22:34:14 +0000
Message-ID: <523669.c5153767365@nixpkgs.nixlore.dev>
In-Reply-To: <523669@nixpkgs.nixlore.dev>
References: <523669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523669#issuecomment-5153767365
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `services.opencloud.settings.sharing.service_account.service_account_id`

wouldn't it need to be `services.opencloud.settings.opencloud.sharing.service_account.service_account_id` ?

after all `settings.<name>` becomes `<name>.yaml` and if I understand correctly, the info is missing inside the `opencloud.yaml` correct?
