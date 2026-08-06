From: "monr3d" <monr3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fosrl-pangolin: No write permissions in the `.next` dir
Date: Thu, 06 Aug 2026 23:47:30 +0000
Message-ID: <538346.c5210046102@nixpkgs.nixlore.dev>
In-Reply-To: <538346@nixpkgs.nixlore.dev>
References: <538346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538346#issuecomment-5210046102
X-GitHub-Login: monr3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
stupid question, have you tried to add that folder to stateDirectory?
`StateDirectory = "/var/lib/pangolin/ /var/lib/pangolin/.next"`
That is how I solved a similar problem in a different service.
