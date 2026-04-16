From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] linux_7_0: init at 7.0
Date: Thu, 16 Apr 2026 14:19:27 +0000
Message-ID: <509596.c4260787431@nixpkgs.nixlore.dev>
In-Reply-To: <509596@nixpkgs.nixlore.dev>
References: <509596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509596#issuecomment-4260787431
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have traditionally always backported bcachefs-tools upgrade since we also backport the kernel versions.
This case however is silly, I simply forgot to backport. It's fine to backport if tests pass.
