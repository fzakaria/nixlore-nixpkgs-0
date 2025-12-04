From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Thu, 04 Dec 2025 13:06:52 +0000
Message-ID: <466847.c3612168797@nixpkgs.nixlore.dev>
In-Reply-To: <466847@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847#issuecomment-3612168797
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing for gnocchiclient :face_with_diagonal_mouth: 
 I do not know if it is because of my setup or general.  
I am currently debugging 
Eg:
```
==================================== ERRORS ====================================
______ ERROR collecting gnocchiclient/tests/functional/test_aggregates.py ______
import file mismatch:
imported module 'gnocchiclient.tests.functional.test_aggregates' has this __file__ attribute:
  /build/source/build/lib/gnocchiclient/tests/functional/test_aggregates.py
which is not the same as the test file we want to collect:
  /build/source/gnocchiclient/tests/functional/test_aggregates.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
```
