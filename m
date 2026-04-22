From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk-udev-rules: 0.27.13 -> 0.1.20
Date: Wed, 22 Apr 2026 19:48:02 +0000
Message-ID: <512473.c4299440641@nixpkgs.nixlore.dev>
In-Reply-To: <512473@nixpkgs.nixlore.dev>
References: <512473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512473#issuecomment-4299440641
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This completely breaks validation, because the rules invoke `qmk_id`, which is not built or installed.
