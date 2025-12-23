From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zscaler-cacert: init at 2025-02-02
Date: Tue, 23 Dec 2025 17:11:04 +0000
Message-ID: <468122.c3687374452@nixpkgs.nixlore.dev>
In-Reply-To: <468122@nixpkgs.nixlore.dev>
References: <468122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468122#issuecomment-3687374452
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will review more and merge later this week, when I will have the opportunity to verify the certificate is the same as the one on my work computer.

@mdaniels5757 Nice, I highly appreciate it :)

Just to reduce possible friction, I'm currently aware of two "root" certificates:

- the one in this PR (third section from the top of DHLs page)
- and the one on the bottom of DHLs page https://keyserver.dhl.com/certificates
  called "[Zscaler Root CA - Superseded](https://keyserver.dhl.com/pki/I3/ZscalerRootCertificate-2048-SHA256_old.crt)"
  
The latter is actually the one I've encountered in existing setups, but the former supersedes it and is compatible (and will last longer).
