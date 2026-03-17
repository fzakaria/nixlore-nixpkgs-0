From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: 1.0.4 update broke the app entirely
Date: Tue, 17 Mar 2026 22:14:33 +0000
Message-ID: <500198.c4078300888@nixpkgs.nixlore.dev>
In-Reply-To: <500198@nixpkgs.nixlore.dev>
References: <500198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500198#issuecomment-4078300888
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@x10an14, yep, because it looks like the issue is not in the flags, but in the `wrapProgram` usage.
