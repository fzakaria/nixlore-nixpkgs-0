From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Sat, 06 Sep 2025 20:14:35 +0000
Message-ID: <440684.c3263180385@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#issuecomment-3263180385
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. As far as I can tell the problem is that `positionSeconds` is of type float64, but the `SeekAbsolute` method on the `ControlledPlayer` is expecting an `int`; so one of the two needs to be modified.
