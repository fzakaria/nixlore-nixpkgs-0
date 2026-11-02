From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: always create the spirv2dxil output
Date: Mon, 02 Nov 2026 13:30:56 +0000
Message-ID: <581769.c6578445379@nixpkgs.nixlore.dev>
In-Reply-To: <581769@nixpkgs.nixlore.dev>
References: <581769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581769#issuecomment-6578445379
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm not fond of triggering a rebuild for default mesa on nixpkgs master just for this, so I merged it to `staging-next` only.  Another option is to (also) add this when mesa update comes, but that should come later than `staging-next` reaching master.
