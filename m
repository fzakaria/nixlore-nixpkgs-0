From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qview: migrate to `Qt6` and add `HEIF` support
Date: Mon, 20 Oct 2025 23:04:30 +0000
Message-ID: <453428.c3424042413@nixpkgs.nixlore.dev>
In-Reply-To: <453428@nixpkgs.nixlore.dev>
References: <453428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453428#issuecomment-3424042413
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback.

As `qView` has supported `Qt6` since version 5.0, I have migrated it from `Qt5` to `Qt6`.

This allows the `kdePackages.kimageformats` library to be used.
