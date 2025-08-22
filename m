From: "ldare373" <ldare373@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich.geodata: Frequent hash mismatches
Date: Fri, 22 Aug 2025 20:39:47 +0000
Message-ID: <433846.c3215577553@nixpkgs.nixlore.dev>
In-Reply-To: <433846@nixpkgs.nixlore.dev>
References: <433846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433846#issuecomment-3215577553
X-GitHub-Login: ldare373
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might create a PR later for this, would the following be an acceptable format for `sources.json`?
```json
{
  "version": "1.138.0",
  "hash": "sha256-yOGqQMy2PdGlHAtfuLB74UokGIwzi3yCiaBOZ/Orsf0=",
  "components": {
    "cli": {
      "npmDepsHash": "sha256-NFEAsy1SabGvQMX+k7jIuBLdfjhb3v9x1O2T9EbTPEM=",
      "version": "2.2.78"
    },
    "server": {
      "npmDepsHash": "sha256-B/j4b0ETfM+K9v757egm1DUTynfnFHb8PVRFhxq1H5Y=",
      "version": "1.138.0"
    },
    "web": {
      "npmDepsHash": "sha256-LkGeZPyfJ6wo1O5I13OL9Iz6mjRNXjTNOi5BVoQWQs4=",
      "version": "1.138.0"
    },
    "open-api/typescript-sdk": {
      "npmDepsHash": "sha256-n1OTaqwfVy3RB6hi2rRGGjSNXsrFRwZMSyKfEuYy57U=",
      "version": "1.138.0"
    },
    "geonames": {
      "files": {
        "cities500.zip": "20250815003647",
        "admin1CodesASCII.txt": "20250815095345",
        "admin1codes.txt": "20100904140043"
      },
      "hash": "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
    }
  }
}
```
