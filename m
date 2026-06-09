From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/aria2: Allow openPorts to be used even when service disabled
Date: Tue, 09 Jun 2026 15:33:42 +0000
Message-ID: <439746.c4661383882@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746#issuecomment-4661383882
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that depnds on the package but there are more knowledgeable people that could answer this in either the matrix chat or on discourse. I just asked in matrix and the consensus there was that if `enable = false;` nothing from the service configuration should have any effect, but there might be other opinions on this topic..
