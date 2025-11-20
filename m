From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Thu, 20 Nov 2025 11:55:47 +0000
Message-ID: <460445.c3557615810@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3557615810
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you think we should handle that if at all?

Oh, I didn't think of that!

As long as NUT upstream encodes the runtime user at configure/build time, I think the best thing we can do in NixOS is to disable allowing *runtime* configuration of the user. IOW, remove the `power.ups.upsmon.user` (and group) options.
