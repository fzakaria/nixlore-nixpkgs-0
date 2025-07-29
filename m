From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Freecad
Date: Tue, 29 Jul 2025 00:46:40 +0000
Message-ID: <425873.c3130221538@nixpkgs.nixlore.dev>
In-Reply-To: <425873@nixpkgs.nixlore.dev>
References: <425873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425873#issuecomment-3130221538
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#424658 didn't fix it for me
```
Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7fbf91c419c0]
#1  /nix/store/cc238fjs80avjnhfqi4l8gwflqa8lb10-libX11-1.8.12/lib/libX11.so.6(XDefaultScreenOfDisplay+0) [0x7fbf91ee84f0]
#2  /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80(+0x4bf088) [0x7fbf94abf088]
#3  /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80(glxglue_init+0x3e) [0x7fbf94abf26e]
#4  /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80(cc_glglue_instance+0x79d) [0x7fbf94abc59d]
#5  0x7fbf9491be68 in SoGLRenderActionP::isDirectRendering(SoState const*) const from /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80+0x48
#6  0x7fbf9491e225 in SoGLRenderActionP::render(SoNode*) from /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80+0xc5
#7  0x7fbf94917632 in SoAction::apply(SoNode*) from /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80+0x412
#8  0x7fbf972f2199 in Gui::SoBoxSelectionRenderAction::apply(SoNode*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0x29
#9  0x7fbf97409da5 in Gui::View3DInventorViewer::renderScene() from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0x155
#10  0x7fbf973b8e85 in SIM::Coin3D::Quarter::QuarterWidget::paintEvent(QPaintEvent*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0x1c5
#11  0x7fbf973c7f11 in SIM::Coin3D::Quarter::SoQTQuarterAdaptor::paintEvent(QPaintEvent*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0x41
#12  0x7fbf93a0d768 in QWidget::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2d8
#13  0x7fbf93a677da in QFrame::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3a
#14  0x7fbf925b7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#15  0x7fbf939a1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#16  0x7fbf96f1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#17  0x7fbf925b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#18  0x7fbf93a03c44 in QWidgetPrivate::sendPaintEvent(QRegion const&) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x64
#19  0x7fbf967ecf50 in QOpenGLWidget::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6OpenGLWidgets.so.6+0x1b0
#20  0x7fbf939a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#21  0x7fbf96f1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#22  0x7fbf925b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#23  0x7fbf93a08dbd in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#24  0x7fbf93a0ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#25  0x7fbf93a088de in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1be
#26  0x7fbf93a08d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#27  0x7fbf93a08b25 in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x405
#28  0x7fbf93a08d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#29  0x7fbf93a0ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#30  0x7fbf93a088de in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1be
#31  0x7fbf93a08d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#32  0x7fbf93a08b25 in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x405
#33  0x7fbf93a08d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#34  0x7fbf93a0ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#35  0x7fbf93bad37a in QMdiSubWindow::eventFilter(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x26a
#36  0x7fbf925b7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#37  0x7fbf939a1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#38  0x7fbf96f1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#39  0x7fbf925b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#40  0x7fbf93a0cfb4 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x304
#41  0x7fbf96ea528b in Gui::Document::createView(Base::Type const&) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0x55b
#42  0x7fbf96e24149 in Gui::Application::slotNewDocument(App::Document const&, bool) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xc59
#43  0x7fbf962f4502 in boost::signals2::detail::signal_impl<void (App::Document const&, bool), boost::signals2::optional_last_value<void>, int, std::less<int>, boost::function<void (App::Document const&, bool)>, boost::function<void (boost::signals2::connection const&, App::Document const&, bool)>, boost::signals2::mutex>::operator()(App::Document const&, bool) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADApp.so+0x2a2
#44  0x7fbf9655f9a5 in App::Application::newDocument(char const*, char const*, bool, bool) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADApp.so+0x1825
#45  0x7fbf96561936 in App::Application::openDocumentPrivate(char const*, char const*, char const*, bool, bool, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >&&) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADApp.so+0x2c6
#46  0x7fbf965627cd in App::Application::openDocuments(std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > const&, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > const*, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > const*, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >*, bool) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADApp.so+0x74d
#47  0x7fbf965646f3 in App::Application::openDocument(char const*, bool) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADApp.so+0xc3
#48  0x7fbf96582307 in App::Application::sOpenDocument(_object*, _object*, _object*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADApp.so+0xf7
#49  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(+0x2753ec) [0x7fbf952753ec]
#50  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1c6) [0x7fbf95183546]
#51  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x12a2) [0x7fbf953c3102]
#52  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(PyEval_EvalCode+0x157) [0x7fbf953d4ae7]
#53  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(+0x3dbc6a) [0x7fbf953dbc6a]
#54  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(+0x3dbea7) [0x7fbf953dbea7]
#55  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(PyRun_StringFlags+0x7c) [0x7fbf953dd4ec]
#56  0x7fbf95d6d868 in Base::InterpreterSingleton::runString[abi:cxx11](char const*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADBase.so+0x68
#57  0x7fbf96f86080 in Gui::Command::_runCommand(char const*, int, Gui::Command::DoCmd_Type, char const*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0x90
#58  0x7fbf96f86210 in Gui::Command::_doCommand(char const*, int, Gui::Command::DoCmd_Type, char const*, ...) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xe0
#59  0x7fbf96e1a56e in Gui::Application::open(char const*, char const*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0x4fe
#60  0x7fbf96f30197 in Gui::ModuleIO::openFile(QString const&) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xe7
#61  0x7fbf79cc3613 in StartGui::StartView::fileCardSelected(QModelIndex const&) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/StartGui.so+0x63
#62  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6(+0x225d6e) [0x7fbf92625d6e]
#63  0x7fbf93cccb6c in QAbstractItemView::clicked(QModelIndex const&) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3c
#64  0x7fbf93cdadbf in QAbstractItemView::mouseReleaseEvent(QMouseEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3bf
#65  0x7fbf93d2fb88 in QListView::mouseReleaseEvent(QMouseEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x28
#66  0x7fbf93a0d768 in QWidget::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2d8
#67  0x7fbf93a677da in QFrame::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3a
#68  0x7fbf925b7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#69  0x7fbf939a1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#70  0x7fbf939acaeb in QApplication::notify(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0xf0b
#71  0x7fbf96f1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#72  0x7fbf925b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#73  0x7fbf939ab439 in QApplicationPrivate::sendMouseEvent(QWidget*, QMouseEvent*, QWidget*, QWidget*, QWidget**, QPointer<QWidget>&, bool, bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x5f9
#74  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x222dff) [0x7fbf93a22dff]
#75  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x225930) [0x7fbf93a25930]
#76  0x7fbf939a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#77  0x7fbf96f1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#78  0x7fbf925b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#79  0x7fbf92e07406 in QGuiApplicationPrivate::processMouseEvent(QWindowSystemInterfacePrivate::MouseEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Gui.so.6+0x3d6
#80  0x7fbf92e76fb4 in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Gui.so.6+0xb4
#81  0x7fbf92e771f0 in QWindowSystemInterface::flushWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Gui.so.6+0x1a0
#82  0x7fbf92616f0a in QObject::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x16a
#83  0x7fbf939a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#84  0x7fbf96f1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#85  0x7fbf925b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#86  0x7fbf925bbf88 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x358
#87  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6(+0x4e5f3f) [0x7fbf928e5f3f]
#88  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0(+0x62f6d) [0x7fbf91103f6d]
#89  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0(+0x652b8) [0x7fbf911062b8]
#90  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7fbf91106b4f]
#91  0x7fbf928e55d3 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x73
#92  0x7fbf925c6e4b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x1bb
#93  0x7fbf925c1ea1 in QCoreApplication::exec() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0xb1
#94  0x7fbf96e29137 in Gui::Application::runApplication() from /nix/store/idjhvy9gbazxfbsnrac5xvcglm27pj8w-freecad-1.0.1/lib/libFreeCADGui.so+0xa67
#95  freecad() [0x407fc0]
#96  /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(+0x2a4d8) [0x7fbf91c2a4d8]
#97  /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x8b) [0x7fbf91c2a59b]
#98  freecad() [0x408325]
```
