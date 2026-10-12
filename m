From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxwidgets_3_3: 3.3.3.1 -> 3.3.4
Date: Mon, 12 Oct 2026 10:13:57 +0000
Message-ID: <572584.c6122201101@nixpkgs.nixlore.dev>
In-Reply-To: <572584@nixpkgs.nixlore.dev>
References: <572584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572584#issuecomment-6122201101
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

orca-slicer failed to build
```

/build/source/src/slic3r/GUI/GUI_ObjectTable.cpp:205:29: error: no type named 'OnComboCloseUp' in 'wxGridCellChoiceEditor'
  205 |     wxGridCellChoiceEditor::OnComboCloseUp(evt);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~^
/build/source/src/slic3r/GUI/GUI_ObjectTable.cpp:418:90: error: no type named 'OnComboCloseUp' in 'wxGridCellChoiceEditor'
  418 | void GridCellChoiceEditor::OnComboCloseUp(wxCommandEvent &evt) { wxGridCellChoiceEditor::OnComboCloseUp(evt); }
      |                                                                  ~~~~~~~~~~~~~~~~~~~~~~~~^
```
