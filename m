From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 13 Nov 2025 19:53:51 +0000
Message-ID: <456702.c3529475493@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#issuecomment-3529475493
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't try it yet, but I think patching out [these lines](https://github.com/deadlock-mod-manager/deadlock-mod-manager/blob/3dbcba3d375da38da48e22d69eb2dc28339bf0f4/apps/desktop/src/app.tsx#L63-L70) will work.

Tested, and it does work. https://github.com/michaelBelsanti/nixpkgs/commit/77253905109b0df1d1e0b36feba2e58d3c2f8730
