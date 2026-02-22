From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: always --update --host shebangs
Date: Sun, 22 Feb 2026 14:30:28 +0000
Message-ID: <481311.c3941057271@nixpkgs.nixlore.dev>
In-Reply-To: <481311@nixpkgs.nixlore.dev>
References: <481311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481311#issuecomment-3941057271
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like it would produce incorrect results when you have e.g. a `foo-config` for the build platform without split outputs and are specifically doing `patchShebangs --build` on it?
