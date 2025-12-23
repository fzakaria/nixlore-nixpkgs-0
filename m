From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: fix missing udev rules (#472729)
Date: Tue, 23 Dec 2025 16:59:07 +0000
Message-ID: <472818.c3687335437@nixpkgs.nixlore.dev>
In-Reply-To: <472818@nixpkgs.nixlore.dev>
References: <472818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472818#issuecomment-3687335437
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`awk 'index($0, "cat > /etc/udev/rules.d/66-sdrplay.rules"){flag=1; next} /EOF/{flag=0} flag'` would be enough?
