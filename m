From: "n3tshift" <n3tshift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh-askpass: init at 10.2.p1
Date: Thu, 15 Jan 2026 08:44:18 +0000
Message-ID: <478773.c3753584581@nixpkgs.nixlore.dev>
In-Reply-To: <478773@nixpkgs.nixlore.dev>
References: <478773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478773#issuecomment-3753584581
X-GitHub-Login: n3tshift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit thanks! i have squashed and pushed my changes to make the whole checks green. the idiomatic way of setting the cwd and make target were giving me a bit of trouble initially as for the former i had to prefix it with openssh-${version} and for the latter s/makeTarget/makeFlags/ otherwise buildPhase wasn't being called

hope this looks okay. overall it's way prettier and makes it more condensed. cheers
