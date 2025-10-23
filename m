From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: remove webkitgtk, cleanup, add maintaner l1npengtul
Date: Thu, 23 Oct 2025 12:34:37 +0000
Message-ID: <454848.c3436693226@nixpkgs.nixlore.dev>
In-Reply-To: <454848@nixpkgs.nixlore.dev>
References: <454848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454848#issuecomment-3436693226
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cool that it just works without it

I've found most of the JUCE plugins only "need" webkit as part of juceaide (read: cmake will complain, the build will succeed fine), the thing that configures the build. The actual plugin doesn't need it.
