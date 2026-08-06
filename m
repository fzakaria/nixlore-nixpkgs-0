From: "thosch-digst" <thosch-digst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestion - new package - pkgs.archi: init at 5.9.0
Date: Thu, 06 Aug 2026 13:12:19 +0000
Message-ID: <549873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549873
X-GitHub-Login: thosch-digst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Archi** is an open source modelling toolkit for creating ArchiMate® models and sketches. It is used by Enterprise Architects and organizations worldwide for architecture planning and visualization.

# Links
Homepage: https://www.archimatetool.com/
Repository: https://github.com/archimatetool/archi
Downloads: https://www.archimatetool.com/download/
FAQ: https://www.archimatetool.com/faq/

# Package Details

| Property | Value |
| -- | -- |
| Package Name | archi |
| Version | 5.9.0 |
| Release Date | April 14, 2026 |
| License | MIT |
| Runtime Dependencies | JRE (Java Runtime Environment) |
| Build Dependencies | Unknown - requires investigation |
| Platforms | Linux (x86_64), macOS (with JRE) |

# Why This Package Is Needed

Archi is widely used in enterprise architecture practice and is the de facto standard open source tool for ArchiMate modelling. There is currently no package available in nixpkgs, which limits accessibility for NixOS users who need this tool.

# Suggested Implementation Notes

 - The application is Java-based, so it requires a JRE at runtime
 - Installation appears to be zip-based with a launcher script
 - May require wrapper to handle JVM invocation properly
 - Consider adding support for both standalone launcher and running via java -jar

# Additional Information

Users interested in this package:

 - Enterprise architects using NixOS or Nix
 - Architecture teams evaluating NixOS for workstations
 - Organizations standardizing on Nix/NixOS with ArchiMate practices

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549873
