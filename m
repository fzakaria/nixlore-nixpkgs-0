From: "ezratweaver" <ezratweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adw-bluetooth: init at 1.0.0
Date: Wed, 03 Dec 2025 19:02:08 +0000
Message-ID: <467511.c3608359733@nixpkgs.nixlore.dev>
In-Reply-To: <467511@nixpkgs.nixlore.dev>
References: <467511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467511#issuecomment-3608359733
X-GitHub-Login: ezratweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, blueman uses rfkill to disable/enable Bluetooth (so does GNOME), which interferes with how I interface with the adapter, I thought I had handled that case gracefully but I guess it behaves differently then I thought.... Thanks for the feedback!
