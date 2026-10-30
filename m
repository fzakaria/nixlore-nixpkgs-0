From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.15.3 -> 0.15.4
Date: Fri, 30 Oct 2026 02:19:54 +0000
Message-ID: <580742.c6513356674@nixpkgs.nixlore.dev>
In-Reply-To: <580742@nixpkgs.nixlore.dev>
References: <580742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580742#issuecomment-6513356674
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`reqwest` test fails due to missing CA certificates, and `rtp` fails for some reason that doesn't seem to be related to packaging (something about mismatching buffer timestamps)

(results for aarch64-linux, but I expect x86_64-linux test failures to be similar)
