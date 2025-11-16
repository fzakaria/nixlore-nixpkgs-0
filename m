From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: remove git build dependency
Date: Sun, 16 Nov 2025 00:51:18 +0000
Message-ID: <462056.c3537216552@nixpkgs.nixlore.dev>
In-Reply-To: <462056@nixpkgs.nixlore.dev>
References: <462056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462056#issuecomment-3537216552
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breakage on Darwin is because of a broken version bump. Revert here: https://github.com/NixOS/nixpkgs/pull/462096
