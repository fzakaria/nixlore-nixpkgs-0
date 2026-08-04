From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "matcha-gtk-theme: remove"
Date: Tue, 04 Aug 2026 04:10:25 +0000
Message-ID: <549019.c5174504981@nixpkgs.nixlore.dev>
In-Reply-To: <549019@nixpkgs.nixlore.dev>
References: <549019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549019#issuecomment-5174504981
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still builds when gtk-engine-murrine is removed and the themes themselves appear to work, but the gtk2 theme files are still included in the output. Should those be removed?
