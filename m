From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utils.escapeSystemdExecArgs escapes systemd magic placeholders
Date: Fri, 27 Nov 2026 01:30:16 +0000
Message-ID: <425577.c7207339459@nixpkgs.nixlore.dev>
In-Reply-To: <425577@nixpkgs.nixlore.dev>
References: <425577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425577#issuecomment-7207339459
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this isn't very useful. It bit me since I tried reusing the same logic I used for vmagent to specify multiple remote write urls, but when specifying `%C` for tmpDataPath, it makes the unit fail miserably. Yay.
