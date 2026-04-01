From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: add extraContainerdSettings option
Date: Wed, 01 Apr 2026 11:14:01 +0000
Message-ID: <503613.r4043422746@nixpkgs.nixlore.dev>
In-Reply-To: <503613@nixpkgs.nixlore.dev>
References: <503613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503613#pullrequestreview-4043422746
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think a better way to do this would be renaming `containerdConfigTemplate` into `containerdSettingsFile` (or possibly `containerd.settingsFile`) and autogenerating it from a new RFC42-ish `containerdSettings`/`containerd.settings` option. AFAIK assertions also aren't usually used in these cases, but a written warning in the option descriptions is probably warranted.
