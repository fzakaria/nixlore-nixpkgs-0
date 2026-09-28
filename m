From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.22.0 -> 0.24.0
Date: Mon, 28 Sep 2026 05:09:38 +0000
Message-ID: <514296.c5863860696@nixpkgs.nixlore.dev>
In-Reply-To: <514296@nixpkgs.nixlore.dev>
References: <514296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514296#issuecomment-5863860696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this broke build on (arch64-)darwin.
Log: https://hydra.nixos.org/build/346751725/step/6/log
/cc @bjornfor

How I blamed this PR?  Just reverting it on current `staging-next` fixes the build for me.
