From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Tue, 06 Oct 2026 18:35:21 +0000
Message-ID: <504118.c6022936049@nixpkgs.nixlore.dev>
In-Reply-To: <504118@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#issuecomment-6022936049
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, full script to test:

```
wget https://github.com/bioproj/metaphlan_toy/raw/refs/heads/master/SRS014476-Supragingival_plaque.fasta.gz
mkdir db
metaphlan --nproc 4 --db_dir ./db --index mpa_vJan21_TOY_CHOCOPhlAnSGB_202103 SRS014476-Supragingival_plaque.fasta.gz --input_type fasta > SRS014476-Supragingival_plaque_profile.txt
```
