From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Processing_4.3.2_=E2=86=92_4.4.7?=
Date: Thu, 11 Sep 2025 16:05:23 +0000
Message-ID: <441815.c3281628746@nixpkgs.nixlore.dev>
In-Reply-To: <441815@nixpkgs.nixlore.dev>
References: <441815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441815#issuecomment-3281628746
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the existing processing package is also not entirely functional. It installs processing, but many extensions/libraries don't work properly and it isn't setup to easily use with video (gstreamer)... so this package might need some work.
