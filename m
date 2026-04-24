From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtwebengine: dependent apps hang on start with GBM warning on NVIDIA
Date: Fri, 24 Apr 2026 04:01:26 +0000
Message-ID: <508998.c4310505267@nixpkgs.nixlore.dev>
In-Reply-To: <508998@nixpkgs.nixlore.dev>
References: <508998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508998#issuecomment-4310505267
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weirdly, on a 5090 running the open 595.58.03 drivers, `QTWEBENGINE_FORCE_USE_GBM=1` fixed it but `QTWEBENGINE_FORCE_USE_GBM=0` did not
