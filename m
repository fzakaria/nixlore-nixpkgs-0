From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_kanidm_1.6.4_=E2=86=92_1.7.3?=
Date: Mon, 01 Sep 2025 14:31:00 +0000
Message-ID: <439180.c3242587494@nixpkgs.nixlore.dev>
In-Reply-To: <439180@nixpkgs.nixlore.dev>
References: <439180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439180#issuecomment-3242587494
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and you can already use kanidm 1.7 by the recommended `services.kanidm.package = pkgs.kanidm_1_7;` 

You don't need to wait for the default version to be updated. In fact, for newer installs we recommend you always pin to a version: https://github.com/NixOS/nixpkgs/blob/d7600c775f877cd87b4f5a831c28aa94137377aa/nixos/modules/services/security/kanidm.nix#L864-L872

I'm specifically responding to the initial request which is for Unstable. If you're actually intending to request 1.7 for stable (25.05), this may never be available as it requires a newer rust which doesn't receive backports. https://github.com/NixOS/nixpkgs/pull/433105
