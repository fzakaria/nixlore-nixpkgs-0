From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pybind11_3_0: init at 3.0.4
Date: Sun, 25 Oct 2026 14:26:19 +0000
Message-ID: <578385.c6398855730@nixpkgs.nixlore.dev>
In-Reply-To: <578385@nixpkgs.nixlore.dev>
References: <578385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578385#issuecomment-6398855730
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd put the openvino and scipp migrations here as part of this PR, to make it clear why is this new 3.0.4 derivation is needed, and to make it easier for everyone to test whether this works.

The other PR request for change asked for pybind package to be a separate merge.  I tested openvino with downgrade
https://github.com/NixOS/nixpkgs/pull/576186
