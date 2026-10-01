From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bibletime
Date: Thu, 01 Oct 2026 17:37:06 +0000
Message-ID: <569101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569101
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Update to the latest unstable point. Build failure occurs. It is also reproduced in hydra.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347088932

### Relevant log output
```console
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
[ 18%] Built target howto_html_de
[ 18%] [1m[34mGenerating docs/howto/html/es/.stamp[0m
Note: namesp. add : added namespace before processing              El Cómo Estudiar la Biblia
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
Note: namesp. add : added namespace before processing              The Biblestudy HowTo
[ 18%] Built target howto_html_es
[ 20%] [1m[34mGenerating docs/howto/html/fi/.stamp[0m
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)Note: namesp. add : added namespace before processing              Raamatuntutkimisen HowTo

Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)Writing h2-basics-approaches.html for sect1(h2-basics-approaches)

Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
[ 20%] Built target howto_html_fi
[ 20%] [1m[34mGenerating docs/howto/html/fr/.stamp[0m
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Note: namesp. add : added namespace before processing              Tutoriel d'étude biblique
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
[ 20%] Built target howto_html_fr
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
[ 20%] [1m[34mGenerating docs/howto/html/hu/.stamp[0m
[ 20%] Built target howto_html_en
[ 21%] [1m[34mGenerating docs/howto/html/it/.stamp[0m
Note: namesp. add : added namespace before processing              Hogyan tanulmányozza a Bibliát
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
[ 21%] Built target howto_html_hu
[ 21%] [1m[34mGenerating docs/howto/html/ja/.stamp[0m
Note: namesp. add : added namespace before processing              聖書研究法
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Note: namesp. add : added namespace before processing              HowTo sullo studio della Bibbia
Writing h2-importance.html for chapter(h2-importance)
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-context.html for section(h2-rules-context)[ 21%] Built target howto_html_ja

Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
[ 21%] [1m[34mGenerating docs/howto/html/ko/.stamp[0m
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
Note: namesp. add : added namespace before processing              성경 공부 요령
[ 21%] Built target howto_html_it
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
[ 22%] [1m[34mGenerating docs/howto/html/lt/.stamp[0m
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
Note: namesp. add : added namespace before processing              Biblijos studijavimo instrukcija
[ 22%] Built target howto_html_ko
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
[ 22%] [1m[34mGenerating docs/howto/html/nl/.stamp[0m
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
[ 22%] Built target howto_html_lt
Note: namesp. add : added namespace before processing              Bijbelstudie HowTo
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
Writing h2-importance-works.html for sect1(h2-importance-works)
[ 23%] [1m[34mGenerating docs/howto/html/pt_BR/.stamp[0m
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
Note: namesp. add : added namespace before processing              Manual de Estudo Bíblico
Element it in namespace 'http://docbook.org/ns/docbook' encountered in para, but no template matches.
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
[ 23%] Built target howto_html_nl
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
[ 23%] [1m[34mGenerating docs/howto/html/ru/.stamp[0m
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
Note: namesp. add : added namespace before processing              Как изучать Библию
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
[ 23%] Built target howto_html_pt_BR
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
[ 23%] [1m[34mGenerating docs/howto/html/th/.stamp[0m
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
[ 23%] Built target howto_html_ru
Note: namesp. add : added namespace before processing              วิธีการศึกษาพระคำภีร์
Writing h2-importance-breathed.html for sect1(h2-importance-breathed)
[ 23%] [1m[34mGenerating docs/handbook/html/uk/.stamp[0m
Writing h2-importance-works.html for sect1(h2-importance-works)
Writing h2-importance-liberates.html for sect1(h2-importance-liberates)
Writing h2-importance-wars.html for sect1(h2-importance-wars)
Writing h2-importance-exhortations.html for sect1(h2-importance-exhortations)
Writing h2-importance-once.html for sect1(h2-importance-once)
Writing h2-importance-supplement.html for sect1(h2-importance-supplement)
Writing h2-importance.html for chapter(h2-importance)
Writing h2-basics-approaches.html for sect1(h2-basics-approaches)
Writing h2-basics-types.html for sect1(h2-basics-types)
Writing h2-basics-interpretation.html for sect1(h2-basics-interpretation)
Writing h2-basics-expository.html for sect1(h2-basics-expository)
Writing h2-basics-worksheet.html for sect1(h2-basics-worksheet)
Writing h2-basics.html for chapter(h2-basics)
Writing h2-rules-context.html for section(h2-rules-context)
Writing h2-rules-hcontest.html for section(h2-rules-hcontest)
Writing h2-rules-normal.html for section(h2-rules-normal)
Writing h2-rules-parables.html for section(h2-rules-parables)
Writing h2-rules.html for chapter(h2-rules)
Writing index.html for book
Note: namesp. add : added namespace before processing              The BibleTime Handbook
[ 23%] Built target howto_html_th
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
[ 24%] [1m[34mGenerating docs/handbook/html/ar/.stamp[0m
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
Note: namesp. add : added namespace before processing              دليل إستخدام بيبل تايم
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
[ 24%] Built target handbook_html_uk
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
[ 24%] [1m[34mGenerating docs/handbook/html/br/.stamp[0m
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
No localization exists for "br" or "". Using default "br".
Note: namesp. add : added namespace before processing              The BibleTime Handbook
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
Writing hdbk-reference.html for chapter(hdbk-reference)
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
No localization exists for "br" or "". Using default "br".
Writing index.html for book
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
[ 25%] Built target handbook_html_br
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
[ 25%] [1m[34mGenerating docs/handbook/html/de/.stamp[0m
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Note: namesp. add : added namespace before processing              Das BibleTime-Handbuch
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
[ 25%] Built target handbook_html_cs
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
[ 25%] [1m[34mGenerating docs/handbook/html/en/.stamp[0m
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Note: namesp. add : added namespace before processing              The BibleTime Handbook
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
[ 25%] Built target handbook_html_de
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
[ 26%] [1m[34mGenerating docs/handbook/html/es/.stamp[0m
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Note: namesp. add : added namespace before processing              El Manual BibleTime
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
[ 26%] Built target handbook_html_en
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
[ 26%] [1m[34mGenerating docs/handbook/html/fi/.stamp[0m
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
[ 26%] Built target handbook_html_es
[ 27%] [1m[34mGenerating docs/handbook/html/fr/.stamp[0m
Note: namesp. add : added namespace before processing              BibleTime käsikirja
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Note: namesp. add : added namespace before processing              Le manuel de BibleTime
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-config.html for chapter(hdbk-config)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Writing hdbk-config.html for chapter(hdbk-config)
[ 27%] Built target handbook_html_fi
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Error: no ID for constraint linkend: "hdbk-reference-menus-window-tile-vertically".
Error: no ID for constraint linkend: "hdbk-reference-menus-window-tile-vertically".
[ 27%] [1m[34mGenerating docs/handbook/html/hu/.stamp[0m
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
[ 27%] Built target handbook_html_fr
Note: namesp. add : added namespace before processing              BibleTime kézikönyv
[ 27%] [1m[34mGenerating docs/handbook/html/it/.stamp[0m
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
Note: namesp. add : added namespace before processing              Il Manuale di BibleTime
Writing hdbk-intro.html for chapter(hdbk-intro)
Error: no ID for constraint linkend: "hdbk-reference- menus-settings".
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
[ 27%] Built target handbook_html_hu
[ 28%] [1m[34mGenerating docs/handbook/html/ko/.stamp[0m
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Note: namesp. add : added namespace before processing              바이블타임 핸드북
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
[ 28%] Built target handbook_html_it
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
[ 28%] [1m[34mGenerating docs/handbook/html/lt/.stamp[0m
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Note: namesp. add : added namespace before processing              BibleTime žinynas
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
[ 28%] Built target handbook_html_ko
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
[ 28%] [1m[34mGenerating docs/handbook/html/nl/.stamp[0m
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Note: namesp. add : added namespace before processing              The BibleTime Handbook
Writing hdbk-intro.html for chapter(hdbk-intro)
[ 28%] Built target handbook_html_lt
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
[ 29%] [1m[34mGenerating docs/handbook/html/pt_BR/.stamp[0m
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
Note: namesp. add : added namespace before processing              O livro de mão do BibleTime
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
[ 29%] Built target handbook_html_nl
Writing hdbk-config.html for chapter(hdbk-config)
[ 29%] [1m[34mGenerating docs/handbook/html/ru/.stamp[0m
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
Note: namesp. add : added namespace before processing              The BibleTime Handbook
Writing hdbk-intro.html for chapter(hdbk-intro)
[ 29%] Built target handbook_html_pt_BR
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
[ 30%] [1m[34mGenerating docs/handbook/html/th/.stamp[0m
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
Note: namesp. add : added namespace before processing              คู่มือ BibleTime
Writing hdbk-intro.html for chapter(hdbk-intro)
Writing hdbk-start-firstrun.html for sect1(hdbk-start-firstrun)
Writing hdbk-term.html for chapter(hdbk-term)
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-op-parts.html for sect1(hdbk-op-parts)
Writing hdbk-op-search.html for sect1(hdbk-op-search)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing hdbk-op-bookshelfmanager.html for sect1(hdbk-op-bookshelfmanager)
Writing index.html for book
Writing hdbk-op-output.html for sect1(hdbk-op-output)
Writing hdbk-op.html for chapter(hdbk-op)
Writing hdbk-config.html for chapter(hdbk-config)
[ 30%] Built target handbook_html_ru
Writing hdbk-reference-works.html for sect1(hdbk-reference-works)
Writing hdbk-reference-shortcuts.html for sect1(hdbk-reference-shortcuts)
Writing hdbk-reference.html for chapter(hdbk-reference)
Writing index.html for book
[ 30%] Built target handbook_html_th
[ 30%] [32mBuilding CXX object CMakeFiles/bibletime_backend.dir/bibletime_backend_autogen/mocs_compilation.cpp.o[0m
[ 31%] [32mBuilding CXX object CMakeFiles/bibletime_backend.dir/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp.o[0m
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:[m[K In member function '[01m[Kvoid BtBookshelfFilterModel::[01;32m[KsetEnabled[m[K(bool)[m[K':
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:38:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid QSortFilterProxyModel::[01;32m[KinvalidateFilter[m[K()[m[K' is deprecated: Use begin/endFilterChange() instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   38 |     [01;35m[KinvalidateFilter()[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~^~[m[K
In file included from [01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/QSortFilterProxyModel:1[m[K,
                 from [01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.h:15[m[K,
                 from [01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:13[m[K:
[01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/qsortfilterproxymodel.h:128:10:[m[K [01;36m[Knote: [m[Kdeclared here
  128 |     void [01;36m[KinvalidateFilter[m[K();
      |          [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:[m[K In member function '[01m[Kvoid BtBookshelfFilterModel::[01;32m[KsetNameFilterRole[m[K(int)[m[K':
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:47:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid QSortFilterProxyModel::[01;32m[KinvalidateFilter[m[K()[m[K' is deprecated: Use begin/endFilterChange() instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   47 |     [01;35m[KinvalidateFilter()[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~^~[m[K
[01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/qsortfilterproxymodel.h:128:10:[m[K [01;36m[Knote: [m[Kdeclared here
  128 |     void [01;36m[KinvalidateFilter[m[K();
      |          [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:[m[K In member function '[01m[Kvoid BtBookshelfFilterModel::[01;32m[KsetNameFilterKeyColumn[m[K(int)[m[K':
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:54:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid QSortFilterProxyModel::[01;32m[KinvalidateFilter[m[K()[m[K' is deprecated: Use begin/endFilterChange() instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   54 |     [01;35m[KinvalidateFilter()[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~^~[m[K
[01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/qsortfilterproxymodel.h:128:10:[m[K [01;36m[Knote: [m[Kdeclared here
  128 |     void [01;36m[KinvalidateFilter[m[K();
      |          [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:[m[K In member function '[01m[Kvoid BtBookshelfFilterModel::[01;32m[KsetNameFilterFixedString[m[K(const QString&)[m[K':
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:61:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid QSortFilterProxyModel::[01;32m[KinvalidateFilter[m[K()[m[K' is deprecated: Use begin/endFilterChange() instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   61 |     [01;35m[KinvalidateFilter()[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~^~[m[K
[01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/qsortfilterproxymodel.h:128:10:[m[K [01;36m[Knote: [m[Kdeclared here
  128 |     void [01;36m[KinvalidateFilter[m[K();
      |          [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:[m[K In member function '[01m[Kvoid BtBookshelfFilterModel::[01;32m[KsetNameFilterCase[m[K(Qt::CaseSensitivity)[m[K':
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:68:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid QSortFilterProxyModel::[01;32m[KinvalidateFilter[m[K()[m[K' is deprecated: Use begin/endFilterChange() instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   68 |     [01;35m[KinvalidateFilter()[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~^~[m[K
[01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/qsortfilterproxymodel.h:128:10:[m[K [01;36m[Knote: [m[Kdeclared here
  128 |     void [01;36m[KinvalidateFilter[m[K();
      |          [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:[m[K In member function '[01m[Kvoid BtBookshelfFilterModel::[01;32m[KsetHiddenFilterRole[m[K(int)[m[K':
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:77:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid QSortFilterProxyModel::[01;32m[KinvalidateFilter[m[K()[m[K' is deprecated: Use begin/endFilterChange() instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   77 |     [01;35m[KinvalidateFilter()[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~^~[m[K
[01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/qsortfilterproxymodel.h:128:10:[m[K [01;36m[Knote: [m[Kdeclared here
  128 |     void [01;36m[KinvalidateFilter[m[K();
      |          [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:[m[K In member function '[01m[Kvoid BtBookshelfFilterModel::[01;32m[KsetHiddenFilterKeyColumn[m[K(int)[m[K':
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:84:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid QSortFilterProxyModel::[01;32m[KinvalidateFilter[m[K()[m[K' is deprecated: Use begin/endFilterChange() instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   84 |     [01;35m[KinvalidateFilter()[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~^~[m[K
[01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/qsortfilterproxymodel.h:128:10:[m[K [01;36m[Knote: [m[Kdeclared here
  128 |     void [01;36m[KinvalidateFilter[m[K();
      |          [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:[m[K In member function '[01m[Kvoid BtBookshelfFilterModel::[01;32m[KsetShowHidden[m[K(bool)[m[K':
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:91:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid QSortFilterProxyModel::[01;32m[KinvalidateFilter[m[K()[m[K' is deprecated: Use begin/endFilterChange() instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   91 |     [01;35m[KinvalidateFilter()[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~^~[m[K
[01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/qsortfilterproxymodel.h:128:10:[m[K [01;36m[Knote: [m[Kdeclared here
  128 |     void [01;36m[KinvalidateFilter[m[K();
      |          [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:[m[K In member function '[01m[Kvoid BtBookshelfFilterModel::[01;32m[KsetShowShown[m[K(bool)[m[K':
[01m[K/build/source/src/backend/bookshelfmodel/btbookshelffiltermodel.cpp:98:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kvoid QSortFilterProxyModel::[01;32m[KinvalidateFilter[m[K()[m[K' is deprecated: Use begin/endFilterChange() instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   98 |     [01;35m[KinvalidateFilter()[m[K;
      |     [01;35m[K~~~~~~~~~~~~~~~~^~[m[K
[01m[K/nix/store/6qkfgq14vwp19v69ciwdrac5yjcrj5qn-qtbase-6.11.2/include/QtCore/qsortfilterproxymodel.h:128:10:[m[K [01;36m[Knote: [m[Kdeclared here
  128 |     void [01;36m[KinvalidateFilter[m[K();
      |          [01;36m[K^~~~~~~~~~~~~~~~[m[K
[ 31%] Built target howto_html
[ 31%] Built target handbook_html
[ 31%] Built target howto
[ 31%] Built target handbook
[ 31%] Built target docs
[ 31%] [32mBuilding CXX object CMakeFiles/bibletime_backend.dir/src/backend/bookshelfmodel/btbookshelfmodel.cpp.o[0m
In file included from [01m[K/build/source/build/bibletime_backend_autogen/ZNV6MPGS4G/../../../src/backend/drivers/cswordbiblemoduleinfo.h:19[m[K,
                 from [01m[K/build/source/build/bibletime_backend_autogen/ZNV6MPGS4G/moc_cswordbiblemoduleinfo.cpp:9[m[K,
                 from [01m[K/build/source/build/bibletime_backend_autogen/mocs_compilation.cpp:10[m[K:
[01m[K/build/source/build/bibletime_backend_autogen/ZNV6MPGS4G/../../../src/backend/drivers/../keys/cswordversekey.h:[m[K In function '[01m[Kbool[01;32m[K operator<=>[m[K(const CSwordVerseKey&, const CSwordVerseKey&)[m[K':
[01m[K/build/source/build/bibletime_backend_autogen/ZNV6MPGS4G/../../../src/backend/drivers/../keys/cswordversekey.h:83:46:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[K[01;32m[Kstd::common_comparison_category_t<std::strong_ordering, std::strong_ordering, std::strong_ordering, std::strong_ordering, std::strong_ordering>[m[K' {aka '[01m[K[01;32m[Kstd::strong_ordering[m[K'} to '[01m[K[01;34m[Kbool[m[K[m[K' in return
   83 |         BibleTime_CSwordVerseKey_DEFINE_COMP([01;32m[K<[m[K=>)
      |                                              [01;32m[K^[m[K
      |                                              [01;32m[K|[m[K
      |                                              [01;32m[Kstd::common_comparison_category_t<std::strong_ordering, std::strong_ordering, std::strong_ordering, std::strong_ordering, std::strong_ordering> {aka std::strong_ordering}[m[K
[01m[K/build/source/build/bibletime_backend_autogen/ZNV6MPGS4G/../../../src/backend/drivers/../keys/cswordversekey.h:78:62:[m[K [01;36m[Knote: [m[Kin definition of macro '[01m[KBibleTime_CSwordVerseKey_DEFINE_COMP[m[K'
   78 |                                   lhs.verse(), lhs.suffix()) [01;36m[Kop[m[K \
      |                                                              [01;36m[K^~[m[K
In file included from [01m[K/build/source/build/bibletime_backend_autogen/PQRTCD6VTJ/../../../src/backend/models/btmoduletextmodel.h:22[m[K,
                 from [01m[K/build/source/build/bibletime_backend_autogen/PQRTCD6VTJ/moc_btmoduletextmodel.cpp:9[m[K,
                 from [01m[K/build/source/build/bibletime_backend_autogen/mocs_compilation.cpp:16[m[K:
[01m[K/build/source/build/bibletime_backend_autogen/PQRTCD6VTJ/../../../src/backend/models/../keys/cswordtreekey.h:[m[K In function '[01m[Kbool[01;32m[K operator<=>[m[K(const CSwordTreeKey&, const CSwordTreeKey&)[m[K':
[01m[K/build/source/build/bibletime_backend_autogen/PQRTCD6VTJ/../../../src/backend/models/../keys/cswordtreekey.h:57:45:[m[K [01;31m[Kerror: [m[Kcannot convert '[01m[K[01;32m[Kstd::strong_ordering[m[K[m[K' to '[01m[K[01;34m[Kbool[m[K[m[K' in return
   57 |         BibleTime_CSwordTreeKey_DEFINE_COMP([01;32m[K<[m[K=>)
      |                                             [01;32m[K^[m[K
      |                                             [01;32m[K|[m[K
      |                                             [01;32m[Kstd::strong_ordering[m[K
[01m[K/build/source/build/bibletime_backend_autogen/PQRTCD6VTJ/../../../src/backend/models/../keys/cswordtreekey.h:55:35:[m[K [01;36m[Knote: [m[Kin definition of macro '[01m[KBibleTime_CSwordTreeKey_DEFINE_COMP[m[K'
   55 |             { return lhs.offset() [01;36m[Kop[m[K rhs.offset(); }
      |                                   [01;36m[K^~[m[K
make[2]: *** [CMakeFiles/bibletime_backend.dir/build.make:85: CMakeFiles/bibletime_backend.dir/bibletime_backend_autogen/mocs_compilation.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:223: CMakeFiles/bibletime_backend.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

Log has been shortened since the field can't be longer than 65536 characters.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20260928.7a0f122`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/s7cw0cq2w6qdqixcif23fsacbka4cv0j-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569101
