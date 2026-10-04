From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 04 Oct 2026 01:25:03 +0000
Message-ID: <567960.c5975372940@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-5975372940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/golang needs to bump the default go version to 1.27, to get it aligned with our release cycle.
Also https://github.com/golang/go/issues/81353 could delay that as a fix will only be available in 1.27.2, but I am not sure how common that bug is outside of prometheus/common and how easily promtheus can trigger it.

edit(@whispersofthedawn): draft bump at #570062
