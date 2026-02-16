From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Mon, 16 Feb 2026 06:29:42 +0000
Message-ID: <490941.c3906692742@nixpkgs.nixlore.dev>
In-Reply-To: <490941@nixpkgs.nixlore.dev>
References: <490941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490941#issuecomment-3906692742
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt uses GTK3 for file dialog but the Qt wrapper doesn't set the right variables. There was an attempt to fix this in #271037 but sadly it has stalled.
