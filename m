From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alcom: crash on launch
Date: Thu, 21 Aug 2025 10:10:42 +0000
Message-ID: <435243.c3209885039@nixpkgs.nixlore.dev>
In-Reply-To: <435243@nixpkgs.nixlore.dev>
References: <435243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435243#issuecomment-3209885039
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it works fine on my machine. You might need to fiddle around with environment variables. Maybe try `WEBKIT_DISABLE_COMPOSITING_MODE=1` and some others you might find in similar issues for apps written in Tauri
