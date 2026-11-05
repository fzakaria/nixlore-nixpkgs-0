From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: run bcachefs-mount-generator in the initrd
Date: Thu, 05 Nov 2026 21:36:55 +0000
Message-ID: <578221.c6670183771@nixpkgs.nixlore.dev>
In-Reply-To: <578221@nixpkgs.nixlore.dev>
References: <578221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578221#issuecomment-6670183771
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 1c89083, it failed on all of my three attempts. On 1c89083 + this change, it failed one out of three. Failures look the same in both scenarios. This feels like some timing issue, but I don't know the root cause.
