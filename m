From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_4_1: init at 4.1.0
Date: Fri, 23 Oct 2026 13:34:12 +0000
Message-ID: <562276.c6366119659@nixpkgs.nixlore.dev>
In-Reply-To: <562276@nixpkgs.nixlore.dev>
References: <562276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562276#issuecomment-6366119659
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As both OpenSSL 4.0 and 4.1 are no LTS releases, I'd like to remove 4.0 when introducing 4.1 IMHO. Please also convert the sole user autopen to 4.1 in a separate commit. Otherwise LGTM.

From https://openssl-library.org/roadmap/index.html:

| Version | Release Type | Release Date | Supported Until | EOL |
|---------|--------------|--------------|-----------------|-----|
| 3.0     | LTS          | 07 Sep 2021  | 07 Sep 2026     | x   |
| 3.1     | Non-LTS      | 14 Mar 2023  | 14 Mar 2025     | x   |
| 3.2     | Non-LTS      | 23 Nov 2023  | 23 Nov 2025     | x   |
| 3.3     | Non-LTS      | 09 Apr 2024  | 09 Apr 2026     | x   |
| 3.4     | Non-LTS      | 22 Oct 2024  | 22 Oct 2026     | x   |
| 3.5     | LTS          | 08 Apr 2025  | 08 Apr 2030     |     |
| 3.6     | Non-LTS      | 01 Oct 2025  | 01 Nov 2026     |     |
| 4.0     | Non-LTS      | 14 Apr 2026  | 14 May 2027     |     |
| 4.1     | Non-LTS      | 23 Oct 2026  | 23 Nov 2027     |     |
| 4.2     | LTS          | Apr 2027     | Apr 2032        |     |
| 5.0     | Non-LTS      | Oct 2027     | Nov 2028        |     |
