From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: don't use `/tmp` as a temp directory
Date: Sat, 14 Feb 2026 03:52:30 +0000
Message-ID: <490281.c3900710103@nixpkgs.nixlore.dev>
In-Reply-To: <490281@nixpkgs.nixlore.dev>
References: <490281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490281#issuecomment-3900710103
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work on this. I'll have a play around with it later, but just for my understanding, what causes this error? Is it having two running builds of isabelle on darwin at the same time, or is it just one running and then isn't cleaned up, causing the next build later to fail? How do I reproduce the error. Thank you so much again for your work!
