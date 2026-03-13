From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 259.3 -> 259.5
Date: Fri, 13 Mar 2026 18:39:09 +0000
Message-ID: <499420.c4057226611@nixpkgs.nixlore.dev>
In-Reply-To: <499420@nixpkgs.nixlore.dev>
References: <499420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499420#issuecomment-4057226611
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really want it avoid patching systemd so that a test od another package passes, esp. If it can be avoided easily by disabling the test or using structuredAttrs on that other package.
