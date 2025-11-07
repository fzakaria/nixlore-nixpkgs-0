From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odamex: 0.9.5 -> 11.1.1
Date: Fri, 07 Nov 2025 22:24:25 +0000
Message-ID: <457213.c3505234908@nixpkgs.nixlore.dev>
In-Reply-To: <457213@nixpkgs.nixlore.dev>
References: <457213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457213#issuecomment-3505234908
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently doesn't work.

Missing `odamex` binary, `odalaunch` returns:
```
(odalaunch:42237): GLib-GIO-ERROR **: 16:19:01.278: No GSettings schemas are installed on the system
Trace/breakpoint trap      (core dumped) odalaunch
[ble: exit 133]
```

 I'd suggest making the changes from a previous PR: https://github.com/yuria256/nixpkgs/commit/40b7c6f8c81c41aeaea4cc2ba947ca0416c41097
