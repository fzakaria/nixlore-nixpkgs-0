From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Type_Confusion_in_V8_in_Google_Chrome_prior_to_144.0.7559.1?= =?utf-8?q?32_=E2=80=A6?=
Date: Sun, 08 Feb 2026 20:54:17 +0000
Message-ID: <487324.c3868250365@nixpkgs.nixlore.dev>
In-Reply-To: <487324@nixpkgs.nixlore.dev>
References: <487324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487324#issuecomment-3868250365
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@LeSuisse](https://github.com/LeSuisse) this and [#487322](https://github.com/NixOS/nixpkgs/issues/487322) are resolved in `google-chrome` (on stable and unstable). Are these GitHub issues supposed to be limited to Google Chrome (in which case these can be closed)? Or does the scope of these GitHub issues also include `ungoogled-chromium`, `chromium`, `microsoft-edge`, etc? (As far as I know these packages either were or are vulnerable to the same issue?)

Yep let's close. The CVE IDs are only assigned to the initial products, the others are rarely added after the initial publication. The other packages will not be found/identified by the security tracker.
