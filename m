From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: compatibility tools missing fonts - displays missing character squares
Date: Tue, 09 Jun 2026 08:57:31 +0000
Message-ID: <527373.c4658119525@nixpkgs.nixlore.dev>
In-Reply-To: <527373@nixpkgs.nixlore.dev>
References: <527373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527373#issuecomment-4658119525
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also seen this happen with SteamVR, I think something font related inside of the FHS for steam is messed up as SteamVR produces the following message as it doesn't have `SYS_CAP_NICE=eip` set for the VR compositor binary, so it is trying to set that as part of first set up (which I know that won't work but this also shows the same issue).

https://github.com/user-attachments/assets/45da516b-6922-44aa-ab2a-f5d3474fe606
