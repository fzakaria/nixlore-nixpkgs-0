From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-rs: 0.14.4 -> 0.15.3
Date: Tue, 21 Jul 2026 12:21:24 +0000
Message-ID: <534714.c5033916464@nixpkgs.nixlore.dev>
In-Reply-To: <534714@nixpkgs.nixlore.dev>
References: <534714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534714#issuecomment-5033916464
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
* enable `livesync` plugin again, was previously disabled due to test failures, but apparently it works fine nowadays
* disable `isobmff` and `webrtc` due to remaining test failures (haven't made any progress on finding the cause)
