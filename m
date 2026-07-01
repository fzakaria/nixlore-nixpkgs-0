From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gram_2.2.0_=E2=86=92_3.0.1?=
Date: Wed, 01 Jul 2026 14:13:06 +0000
Message-ID: <537424.c4856037211@nixpkgs.nixlore.dev>
In-Reply-To: <537424@nixpkgs.nixlore.dev>
References: <537424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537424#issuecomment-4856037211
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gram 3.0 requires Rust 1.96, so the current staging cycle will need to finish before the update can land, but we can already target the PR at staging-next: https://nixpk.gs/pr-tracker.html?pr=525279

Edit: currently testing if 3.0.1 still builds with 1.95 eventhough upstream release is built with 1.96
Edit 2: yup works fine, no need to wait for staging-next
