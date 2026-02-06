From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Type_Confusion_in_V8_in_Google_Chrome_prior_to_144.0.7559.1?= =?utf-8?q?32_=E2=80=A6?=
Date: Fri, 06 Feb 2026 10:40:43 +0000
Message-ID: <487324.c3859595323@nixpkgs.nixlore.dev>
In-Reply-To: <487324@nixpkgs.nixlore.dev>
References: <487324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487324#issuecomment-3859595323
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed for `google-chrome` on unstable and 25.11 via https://github.com/NixOS/nixpkgs/pull/486708 and https://github.com/NixOS/nixpkgs/pull/486719

Darwin is currently outdated due to unannounced changes in Google's updater mechanism. These have been explicitly marked as vulnerable in https://github.com/NixOS/nixpkgs/pull/486721 and https://github.com/NixOS/nixpkgs/pull/486763
