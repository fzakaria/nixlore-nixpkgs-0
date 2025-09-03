From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make 'marked as insecure, refusing to evaluate' eval errors' cause more obvious
Date: Wed, 03 Sep 2025 02:10:57 +0000
Message-ID: <438881.c3247441547@nixpkgs.nixlore.dev>
In-Reply-To: <438881@nixpkgs.nixlore.dev>
References: <438881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438881#issuecomment-3247441547
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth: adding `--trace` to my command at least let me run down what I was installing that was pulling this insecure dependency in. In my case, it was `jellyfin-media-player`
